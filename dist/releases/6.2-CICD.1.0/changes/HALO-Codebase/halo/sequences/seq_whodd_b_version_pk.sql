-- liquibase formatted sql
-- changeset HALO:1764328953079 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_version_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_version_pk.sql:null:a6e304868c889c691e517f24bce2b58d45bc9a92:create

create sequence halo.seq_whodd_b_version_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

