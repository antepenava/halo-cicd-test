-- liquibase formatted sql
-- changeset HALO:1764328985520 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_pt_gender_specific.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_pt_gender_specific.sql:null:351d4d4f707eb2eee99d3e92cc260e867303bd32:create

create or replace editionable synonym halo.meddra_pt_gender_specific for halodb.vw_meddra_pt_gender_specific;

