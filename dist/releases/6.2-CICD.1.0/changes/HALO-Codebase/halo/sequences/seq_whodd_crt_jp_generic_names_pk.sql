-- liquibase formatted sql
-- changeset HALO:1764328957619 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_generic_names_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_generic_names_pk.sql:null:a788bf6e5061a700cd0c62bb70325320c1e59da5:create

create sequence halo.seq_whodd_crt_jp_generic_names_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

