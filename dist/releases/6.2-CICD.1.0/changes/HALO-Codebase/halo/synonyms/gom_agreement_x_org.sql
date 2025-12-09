-- liquibase formatted sql
-- changeset HALO:1764328961999 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_agreement_x_org.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_agreement_x_org.sql:null:d7c1b6bd7c57497056de5d48172f4ce067684f9b:create

create or replace editionable synonym halo.gom_agreement_x_org for halodb.vw_gom_agreement_x_org;

