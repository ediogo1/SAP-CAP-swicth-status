using qmacro from '../db/schema';

@path : 'orders'
service OrderService {

  entity Orders as projection on qmacro.Orders
    actions {
      action approve();
      action reject();
      action cancel();
      action reset();
    };

  annotate Orders with @flow.status: status actions {
   //It's possible to have multiple from states
    approve @from: [#New, #Rejected] @to: #Approved;
    reject  @from: #New @to: #Rejected;
    cancel  @from: #Approved @to: #Rejected;
    reset   @from: #Rejected @to: #New;
  };
}
