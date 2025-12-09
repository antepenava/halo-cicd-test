-- liquibase formatted sql
-- changeset HALO:1764328962141 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_agreements.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_agreements.sql:null:c7a213be31d64971f17288a324f509033b628ce4:create

create or replace editionable synonym halo.gom_agreements for halodb.vw_gom_agreements;

