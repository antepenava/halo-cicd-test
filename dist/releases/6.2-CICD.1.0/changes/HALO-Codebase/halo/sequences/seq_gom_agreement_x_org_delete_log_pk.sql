-- liquibase formatted sql
-- changeset HALO:1764328922724 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_agreement_x_org_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_agreement_x_org_delete_log_pk.sql:null:b143680006b0d9ef0d4004d0875469c350b28376:create

create sequence halo.seq_gom_agreement_x_org_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

