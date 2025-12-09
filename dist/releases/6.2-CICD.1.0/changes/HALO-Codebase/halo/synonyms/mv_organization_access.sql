-- liquibase formatted sql
-- changeset HALO:1764328999174 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mv_organization_access.sql
-- sqlcl_snapshot src/database/halo/synonyms/mv_organization_access.sql:null:35bb44033538935468dcbd56570c6cf8d86dc3da:create

create or replace editionable synonym halo.mv_organization_access for halodb.vw_mv_organization_access;

