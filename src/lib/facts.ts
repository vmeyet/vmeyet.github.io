export type Fact = {
  label: string;
  value: string;
};

export function knownFacts(facts: readonly { label: string; value: string | undefined }[]): readonly Fact[] {
  return facts.filter((fact): fact is Fact => fact.value !== undefined);
}
