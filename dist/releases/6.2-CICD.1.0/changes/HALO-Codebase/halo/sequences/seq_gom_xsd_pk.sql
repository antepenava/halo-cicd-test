-- liquibase formatted sql
-- changeset HALO:1764328933537 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_xsd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_xsd_pk.sql:null:9a45a54a55ebdf9174828d6b8ef04e1da17934ef:create

create sequence halo.seq_gom_xsd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order nocycle
nokeep noscale global;

