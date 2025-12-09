-- liquibase formatted sql
-- changeset HALO:1764328921623 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_extensive_review_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_extensive_review_pk.sql:null:201d95391f1db80c8f61c2dd01dc42888615768e:create

create sequence halo.seq_extensive_review_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

