-- liquibase formatted sql
-- changeset HALO:1764328959084 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_version_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_version_pk.sql:null:c277e843fd5e0521854c7f2b01e67b42f2715b8e:create

create sequence halo.seq_whodd_sdg_version_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

