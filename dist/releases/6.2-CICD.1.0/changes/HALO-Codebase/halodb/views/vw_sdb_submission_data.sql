-- liquibase formatted sql
-- changeset HALODB:1764329939723 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_sdb_submission_data.sql
-- sqlcl_snapshot src/database/halodb/views/vw_sdb_submission_data.sql:null:836deeec32ea3b2887a74794a1a10bb82db07c6e:create

create or replace force editionable view halodb.vw_sdb_submission_data (
    id,
    submitdate,
    regreptrule,
    country,
    destination,
    duedate,
    submissiontype,
    regreportid,
    reportstatus,
    sdbnumber,
    processed,
    process_record_id,
    reportform,
    process_record_revision,
    serious,
    seriousnessdeath,
    seriousnesslifethreatening,
    fulfillexpeditecriteria,
    submissionversion,
    c11,
    product,
    eventllt,
    coi,
    related,
    listed,
    case_id,
    aware_date,
    nullifyammend,
    entity_id
) as
    select
        src.id,
        src.submitdate,
        src.regreptrule,
        src.country,
        src.destination,
        src.duedate,
        src.submissiontype,
        src.regreportid,
        src.reportstatus,
        src.sdbnumber,
        src.processed,
        src.process_record_id,
        src.reportform,
        src.process_record_revision,
        src.serious,
        src.seriousnessdeath,
        src.seriousnesslifethreatening,
        src.fulfillexpeditecriteria,
        src.submissionversion,
        src.c11,
        src.product,
        src.eventllt,
        src.coi,
        src.related,
        src.listed,
        src.case_id,
        src.aware_date,
        src.nullifyammend,
        src.entity_id
    from
        halodb.sdb_submission_data src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

