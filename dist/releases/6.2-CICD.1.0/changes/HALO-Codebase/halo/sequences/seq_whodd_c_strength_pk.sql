-- liquibase formatted sql
-- changeset HALO:1764328956023 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_strength_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_strength_pk.sql:null:e542d847dbf882ed4797f865f2b893b550759063:create

create sequence halo.seq_whodd_c_strength_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

