-- liquibase formatted sql
-- changeset HALO:1764328958602 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_content_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_content_pk.sql:null:076546a144d9bb4b61c0769513521e6f5224631a:create

create sequence halo.seq_whodd_sdg_content_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

