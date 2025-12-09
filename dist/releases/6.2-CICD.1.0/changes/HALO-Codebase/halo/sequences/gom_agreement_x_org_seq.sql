-- liquibase formatted sql
-- changeset HALO:1764328912652 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_agreement_x_org_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_agreement_x_org_seq.sql:null:ed386271ef8fac2e640f85adc59b143c25625e09:create

create sequence halo.gom_agreement_x_org_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

