-- liquibase formatted sql
-- changeset HALO:1764329002755 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_atc_classification_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_atc_classification_cd.sql:null:4ec7df57534c1be36d4c92ee3ac732c2d71e717c:create

create or replace editionable synonym halo.whodd_b_atc_classification_cd for halodb.vw_whodd_b_atc_classification_cd;

