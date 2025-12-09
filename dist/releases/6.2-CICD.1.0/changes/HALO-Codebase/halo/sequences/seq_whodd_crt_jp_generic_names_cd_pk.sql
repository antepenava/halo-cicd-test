-- liquibase formatted sql
-- changeset HALO:1764328957504 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_generic_names_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_generic_names_cd_pk.sql:null:dbf56b50056d6752edd5b4c989045fac17daca26:create

create sequence halo.seq_whodd_crt_jp_generic_names_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

