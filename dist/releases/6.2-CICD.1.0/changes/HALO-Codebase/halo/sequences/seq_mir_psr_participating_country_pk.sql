-- liquibase formatted sql
-- changeset HALO:1764328943735 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_psr_participating_country_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_psr_participating_country_pk.sql:null:62a70c776524d4a094e3a6912ddfcd045e612912:create

create sequence halo.seq_mir_psr_participating_country_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

