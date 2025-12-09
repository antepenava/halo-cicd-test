-- liquibase formatted sql
-- changeset HALO:1764328923475 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_collection_x_prd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_collection_x_prd_pk.sql:null:c75e947bd23083d54e6be8f10b9f563abc7175ee:create

create sequence halo.seq_gom_collection_x_prd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

