-- liquibase formatted sql
-- changeset HALO:1764328991918 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_pmcfpmpf_id.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_pmcfpmpf_id.sql:null:65bb9581ed4f195aaa1538590e3ce1e1a2846ca5:create

create or replace editionable synonym halo.mir_pmcfpmpf_id for halodb.vw_mir_pmcfpmpf_id;

