-- liquibase formatted sql
-- changeset HALO:1764328941244 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_distribution_country_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_distribution_country_pk.sql:null:8bed221c65b356f53ca660ad37201d68c653bc21:create

create sequence halo.seq_mir_distribution_country_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

