-- liquibase formatted sql
-- changeset HALO:1764328958808 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_scope_lx_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_scope_lx_cd_pk.sql:null:45ab2f711e4987877406553f780d61922a86bf28:create

create sequence halo.seq_whodd_sdg_scope_lx_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

