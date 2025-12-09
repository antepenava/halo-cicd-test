-- liquibase formatted sql
-- changeset HALO:1764328923220 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_collection_x_prd_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_collection_x_prd_cd_pk.sql:null:bb51799206bf8827ff1d1a801076133287d5ba55:create

create sequence halo.seq_gom_collection_x_prd_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

