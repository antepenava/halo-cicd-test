-- liquibase formatted sql
-- changeset HALO:1764328924357 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_dev_distrib_country_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_dev_distrib_country_pk.sql:null:c0144fe620253ebbfcdec9fb950021d2fdab6b5d:create

create sequence halo.seq_gom_dev_distrib_country_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

