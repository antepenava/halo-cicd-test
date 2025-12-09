-- liquibase formatted sql
-- changeset HALO:1764328918175 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_risk_x_rmm_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_risk_x_rmm_seq.sql:null:4eb43f8f9054e87d9bd07aa73609912365ed949d:create

create sequence halo.gom_risk_x_rmm_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

