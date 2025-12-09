-- liquibase formatted sql
-- changeset HALO:1764328933303 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_wf_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_wf_temp_audit_pk.sql:null:aa08666663e58a61bf5d942387db4024cc786ced:create

create sequence halo.seq_gom_wf_temp_audit_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

