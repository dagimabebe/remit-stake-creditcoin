describe('RemitStack Demo Flow', () => {
  it('completes the full remittance-to-loan cycle', () => {
    cy.visit('/');
    
    // 1. Seed
    cy.contains('1. Seed System').click();
    cy.wait(1000); // Wait for seed
    
    // 2. Remittance
    cy.contains('2. Receive Remittance').should('not.be.disabled');
    cy.contains('2. Receive Remittance').click();
    
    // 3. Verify LTV increase
    cy.contains('LTV RATIO').should('exist');
    cy.get('.text-4xl').should(($div) => {
      const text = $div.text();
      const number = parseInt(text);
      expect(number).to.be.gt(20);
    });
    
    // 4. Check eligibility
    cy.contains('Eligible for Loan').should('be.visible');
  });
});
