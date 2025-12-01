export function getCityTime(currentDate: Date, timeZone: string): string {
  const formatter = new Intl.DateTimeFormat('en-US', {
    hour: '2-digit',
    minute: '2-digit',
    hour12: false,
    timeZone
  });

  const raw = formatter.format(currentDate); // sometimes '24:25' on buggy runtimes
  const parts = raw.split(':');

  const hStr = parts[0];
  const mStr = parts.length > 1 ? parts[1] : '00';

  const hNum = parseInt(hStr, 10);
  if (isNaN(hNum)) {
    return raw; // fallback
  }

  const fixedHour = (hNum + 24) % 24; // 24 -> 0 (and keeps others valid)
  const hh = (fixedHour < 10 ? '0' : '') + fixedHour;

  const result = hh + ':' + mStr;
  return result;
}

export function getTimeDifferenceLabel(currentDate: Date, cityTimeZone: string): string {
  // Local time parts
  const localDay = currentDate.getDate();
  const localHour = currentDate.getHours();
  const localMinute = currentDate.getMinutes();

  // City time parts via Intl
  const fmt = new Intl.DateTimeFormat('en-US', {
    timeZone: cityTimeZone,
    hour12: false,
    day: '2-digit',
    hour: '2-digit',
    minute: '2-digit',
  });

  const parts = fmt.formatToParts(currentDate);

  let cityDay = NaN;
  let cityHour = NaN;
  let cityMinute = NaN;

  for (let i = 0; i < parts.length; i++) {
    const p = parts[i];
    if (p.type === 'day') {
      cityDay = parseInt(p.value, 10);
    } else if (p.type === 'hour') {
      cityHour = parseInt(p.value, 10);
    } else if (p.type === 'minute') {
      cityMinute = parseInt(p.value, 10);
    }
  }

  if (isNaN(cityDay) || isNaN(cityHour) || isNaN(cityMinute)) {
    return 'Today +0HRS';
  }

  // Normalize buggy "24" hour (seen on some runtimes as end-of-day)
  // Treat 24:xx as 00:xx of the same day.
  if (cityHour >= 24) {
    cityHour = cityHour % 24;
  }

  // Handle month boundary (simple wrap: difference is always -1, 0, or +1)
  let dayDiff = cityDay - localDay;
  if (dayDiff > 15) {
    dayDiff -= 31;
  } else if (dayDiff < -15) {
    dayDiff += 31;
  }

  // Total minutes difference including day shift
  const localTotalMin = localHour * 60 + localMinute;
  const cityTotalMin = cityHour * 60 + cityMinute + dayDiff * 1440;

  const diffMin = cityTotalMin - localTotalMin;
  const diffHrs = Math.round(diffMin / 60); // real hour difference (can be negative or positive)

  // Day label from dayDiff
  let dayLabel = 'Today';
  if (dayDiff === 1) {
    dayLabel = 'Tomorrow';
  } else if (dayDiff === -1) {
    dayLabel = 'Yesterday';
  }

  // Hours label
  let hrsLabel: string;
  if (diffHrs === 0) {
    hrsLabel = '+0HRS';
  } else if (diffHrs > 0) {
    hrsLabel = `+${diffHrs}HRS`;
  } else {
    hrsLabel = `${diffHrs}HRS`;
  }
  return `${dayLabel}, ${hrsLabel}`;
}