-- liquibase formatted sql
-- changeset HALO:1764328938087 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_serious_terms_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_serious_terms_pk.sql:null:8015db702cf87ad5d6f8978742defb16a1b759cc:create

create sequence halo.seq_meddra_serious_terms_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

