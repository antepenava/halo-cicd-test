-- liquibase formatted sql
-- changeset HALO:1764328955701 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_reference_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_reference_cd_pk.sql:null:587f453f2a837cc089be95f570ff2e95e3effc42:create

create sequence halo.seq_whodd_c_reference_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

