export const PLANS = {
  starter: { name: 'Starter', price: '£19.99', videos: 10 },
  pro: { name: 'Pro', price: '£39.99', videos: 30 },
  premium: { name: 'Premium', price: '£79.99', videos: 60 }
} as const;
export type PlanKey = keyof typeof PLANS;
