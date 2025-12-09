-- liquibase formatted sql
-- changeset HALO:1764328928380 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_halo_api_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_halo_api_pk.sql:null:f35375b97163ffea4455181678458ab5a50553d2:create

create sequence halo.seq_gom_halo_api_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

