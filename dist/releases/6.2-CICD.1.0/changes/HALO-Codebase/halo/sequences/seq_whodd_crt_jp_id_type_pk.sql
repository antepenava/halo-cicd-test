-- liquibase formatted sql
-- changeset HALO:1764328958006 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_id_type_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_id_type_pk.sql:null:4b0468de5b499ddf5ac061210ea4e06535b1a429:create

create sequence halo.seq_whodd_crt_jp_id_type_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

