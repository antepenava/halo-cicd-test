-- liquibase formatted sql
-- changeset HALO:1764328937484 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_low_level_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_low_level_term_pk.sql:null:2719967f88e4f266fc3c6efeab87fa459170db8f:create

create sequence halo.seq_meddra_seq_low_level_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

