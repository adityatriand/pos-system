export const formatCurrency = (amount: number): string => {
  const numAmount = amount;
  if (isNaN(numAmount)) {
    return "0";
  }
  return new Intl.NumberFormat("id-ID").format(numAmount);
};
