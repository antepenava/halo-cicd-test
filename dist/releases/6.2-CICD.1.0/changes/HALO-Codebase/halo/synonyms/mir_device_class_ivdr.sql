-- liquibase formatted sql
-- changeset HALO:1764328989216 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_device_class_ivdr.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_device_class_ivdr.sql:null:55f8970b1d269d0ee10a14d74701005587183cb5:create

create or replace editionable synonym halo.mir_device_class_ivdr for halodb.vw_mir_device_class_ivdr;

