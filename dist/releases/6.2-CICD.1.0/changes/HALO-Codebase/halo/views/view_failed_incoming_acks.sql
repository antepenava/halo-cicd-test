-- liquibase formatted sql
-- changeset HALO:1764329050286 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_failed_incoming_acks.sql
-- sqlcl_snapshot src/database/halo/views/view_failed_incoming_acks.sql:null:9d4ad4542565e786720223b3925310a330bdbba8:create

create or replace force editionable view halo.view_failed_incoming_acks (
    type,
    name,
    reportid,
    error,
    processed_date
) as
    with source as (
        select
            upper(substr(xml_file_name,
                         length(xml_file_name) - 2,
                         length(xml_file_name)))                                                                           type,
            xml_file_name                                                                                     name,
            substr(xml_data,
                   instr(xml_data, '<safetyreportid>') + 16,
                   instr(xml_data, '</safetyreportid>') - instr(xml_data, '<safetyreportid>') - 16)           reportid,
            substr(xml_data,
                   instr(xml_data, '<parsingerrormessage>') + 21,
                   instr(xml_data, '</parsingerrormessage>') - instr(xml_data, '<parsingerrormessage>') - 21) error,
            xml_load_date                                                                                     processed_date
        from
            gom_e2br3_ack_imp_queue
        where
            subm_master_id is null
        order by
            xml_load_date desc
    )
    select
        type,
        name,
        reportid,
        error,
        processed_date
    from
        source
    where
        type = 'ACK'
    order by
        5 desc;

