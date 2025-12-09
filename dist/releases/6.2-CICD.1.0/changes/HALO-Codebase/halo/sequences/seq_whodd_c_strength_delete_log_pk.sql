-- liquibase formatted sql
-- changeset HALO:1764328955955 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_strength_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_strength_delete_log_pk.sql:null:a7eb2025762efbd679870dbe6b4eb9f2928fd269:create

create sequence halo.seq_whodd_c_strength_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

