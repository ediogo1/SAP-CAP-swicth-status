using qmacro from '../db/schema';

@path : 'switch'
service SwitchService {

  entity Switches as projection on qmacro.Switches
    actions {
      action flipUp();
      action flipDown();
    };

  annotate Switches with @flow.status: status actions {
    flipUp   @from: #Down @to: #Up;
    flipDown @from: #Up   @to: #Down;
  };
}
