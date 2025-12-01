import { StaticCityClock } from './StaticCityClock'

export const CITY_CLOCKS_EUROPE: StaticCityClock[] = [
  {
    id: 'DE_BERLIN',
    name: 'Berlin',
    country: 'Germany',
    timeZone: 'Europe/Berlin'
  },
  {
    id: 'FR_PARIS',
    name: 'Paris',
    country: 'France',
    timeZone: 'Europe/Paris'
  },
  {
    id: 'GB_LONDON',
    name: 'London',
    country: 'United Kingdom',
    timeZone: 'Europe/London'
  },
  {
    id: 'IT_ROME',
    name: 'Rome',
    country: 'Italy',
    timeZone: 'Europe/Rome'
  },
  {
    id: 'ES_MADRID',
    name: 'Madrid',
    country: 'Spain',
    timeZone: 'Europe/Madrid'
  },
  {
    id: 'NL_AMSTERDAM',
    name: 'Amsterdam',
    country: 'Netherlands',
    timeZone: 'Europe/Amsterdam'
  },
  {
    id: 'SE_STOCKHOLM',
    name: 'Stockholm',
    country: 'Sweden',
    timeZone: 'Europe/Stockholm'
  },
  {
    id: 'NO_OSLO',
    name: 'Oslo',
    country: 'Norway',
    timeZone: 'Europe/Oslo'
  },
  {
    id: 'CH_BERN',
    name: 'Bern',
    country: 'Switzerland',
    timeZone: 'Europe/Zurich'
  },
  {
    id: 'PL_WARSAW',
    name: 'Warsaw',
    country: 'Poland',
    timeZone: 'Europe/Warsaw'
  },
  {
    id: 'TR_ISTANBUL',
    name: 'Istanbul',
    country: 'Turkey',
    timeZone: 'Europe/Istanbul'
  }
];

export const CITY_CLOCKS_AMERICAS: StaticCityClock[] = [
  {
    id: 'US_DC',
    name: 'Washington D.C.',
    country: 'USA',
    timeZone: 'America/New_York'
  },
  {
    id: 'CA_OTTAWA',
    name: 'Ottawa',
    country: 'Canada',
    timeZone: 'America/Toronto'
  },
  {
    id: 'MX_MEXICO_CITY',
    name: 'Mexico City',
    country: 'Mexico',
    timeZone: 'America/Mexico_City'
  },
  {
    id: 'BR_BRASILIA',
    name: 'Brasília',
    country: 'Brazil',
    timeZone: 'America/Sao_Paulo'
  },
  {
    id: 'AR_BUENOS_AIRES',
    name: 'Buenos Aires',
    country: 'Argentina',
    timeZone: 'America/Argentina/Buenos_Aires'
  },
  {
    id: 'CL_SANTIAGO',
    name: 'Santiago',
    country: 'Chile',
    timeZone: 'America/Santiago'
  },
  {
    id: 'CO_BOGOTA',
    name: 'Bogotá',
    country: 'Colombia',
    timeZone: 'America/Bogota'
  },
  {
    id: 'PE_LIMA',
    name: 'Lima',
    country: 'Peru',
    timeZone: 'America/Lima'
  },
  {
    id: 'CU_HAVANA',
    name: 'Havana',
    country: 'Cuba',
    timeZone: 'America/Havana'
  }
];

export const CITY_CLOCKS_ASIA: StaticCityClock[] = [
  {
    id: 'JP_TOKYO',
    name: 'Tokyo',
    country: 'Japan',
    timeZone: 'Asia/Tokyo'
  },
  {
    id: 'CN_BEIJING',
    name: 'Beijing',
    country: 'China',
    timeZone: 'Asia/Shanghai'
  },
  {
    id: 'IN_NEW_DELHI',
    name: 'New Delhi',
    country: 'India',
    timeZone: 'Asia/Kolkata'
  },
  {
    id: 'KR_SEOUL',
    name: 'Seoul',
    country: 'South Korea',
    timeZone: 'Asia/Seoul'
  },
  {
    id: 'SG_SINGAPORE',
    name: 'Singapore',
    country: 'Singapore',
    timeZone: 'Asia/Singapore'
  },
  {
    id: 'TH_BANGKOK',
    name: 'Bangkok',
    country: 'Thailand',
    timeZone: 'Asia/Bangkok'
  },
  {
    id: 'MY_KUALA_LUMPUR',
    name: 'Kuala Lumpur',
    country: 'Malaysia',
    timeZone: 'Asia/Kuala_Lumpur'
  },
  {
    id: 'ID_JAKARTA',
    name: 'Jakarta',
    country: 'Indonesia',
    timeZone: 'Asia/Jakarta'
  },
  {
    id: 'PH_MANILA',
    name: 'Manila',
    country: 'Philippines',
    timeZone: 'Asia/Manila'
  },
  {
    id: 'AE_ABU_DHABI',
    name: 'Abu Dhabi',
    country: 'UAE',
    timeZone: 'Asia/Dubai'
  }
];

export const CITY_CLOCKS_AFRICA: StaticCityClock[] = [
  {
    id: 'EG_CAIRO',
    name: 'Cairo',
    country: 'Egypt',
    timeZone: 'Africa/Cairo'
  },
  {
    id: 'ZA_PRETORIA',
    name: 'Pretoria',
    country: 'South Africa',
    timeZone: 'Africa/Johannesburg'
  },
  {
    id: 'NG_ABUJA',
    name: 'Abuja',
    country: 'Nigeria',
    timeZone: 'Africa/Lagos'
  },
  {
    id: 'KE_NAIROBI',
    name: 'Nairobi',
    country: 'Kenya',
    timeZone: 'Africa/Nairobi'
  },
  {
    id: 'MA_RABAT',
    name: 'Rabat',
    country: 'Morocco',
    timeZone: 'Africa/Casablanca'
  },
  {
    id: 'ET_ADDIS_ABABA',
    name: 'Addis Ababa',
    country: 'Ethiopia',
    timeZone: 'Africa/Addis_Ababa'
  },
  {
    id: 'GH_ACCRA',
    name: 'Accra',
    country: 'Ghana',
    timeZone: 'Africa/Accra'
  },
  {
    id: 'DZ_ALGIERS',
    name: 'Algiers',
    country: 'Algeria',
    timeZone: 'Africa/Algiers'
  }
];

export const CITY_CLOCKS_OCEANIA: StaticCityClock[] = [
  {
    id: 'AU_CANBERRA',
    name: 'Canberra',
    country: 'Australia',
    timeZone: 'Australia/Sydney'
  },
  {
    id: 'NZ_WELLINGTON',
    name: 'Wellington',
    country: 'New Zealand',
    timeZone: 'Pacific/Auckland'
  },
  {
    id: 'CK_RAROTONGA',
    name: 'Avarua',
    country: 'Cook Islands',
    timeZone: 'Pacific/Rarotonga'
  },
  {
    id: 'PG_PORT_MORESBY',
    name: 'Port Moresby',
    country: 'Papua New Guinea',
    timeZone: 'Pacific/Port_Moresby'
  },
  {
    id: 'FJ_SUVA',
    name: 'Suva',
    country: 'Fiji',
    timeZone: 'Pacific/Fiji'
  }
];

export const ALL_CITIES: StaticCityClock[] = [
  ...CITY_CLOCKS_EUROPE,
  ...CITY_CLOCKS_AMERICAS,
  ...CITY_CLOCKS_ASIA,
  ...CITY_CLOCKS_AFRICA,
  ...CITY_CLOCKS_OCEANIA
].sort((a, b) => a.name.localeCompare(b.name));

export const CITY_ALPHABETS = Array.from(
  new Set(ALL_CITIES.map(city => city.name.charAt(0).toUpperCase()))
).sort();
