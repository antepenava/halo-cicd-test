-- liquibase formatted sql
-- changeset HALODB:1764329097752 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_linked_records_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_linked_records_pk.sql:null:e9e977a726dd94d3a0cdf04d53be786da67b5656:create

create unique index halodb.gom_process_master_linked_records_pk on
    halodb.gom_process_master_linked_records (
        id
    );

