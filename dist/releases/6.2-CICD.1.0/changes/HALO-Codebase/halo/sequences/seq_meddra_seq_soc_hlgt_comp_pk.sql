-- liquibase formatted sql
-- changeset HALO:1764328937813 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_soc_hlgt_comp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_soc_hlgt_comp_pk.sql:null:668af86739aef137b1a35a992a497494e0b1d0c8:create

create sequence halo.seq_meddra_seq_soc_hlgt_comp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

