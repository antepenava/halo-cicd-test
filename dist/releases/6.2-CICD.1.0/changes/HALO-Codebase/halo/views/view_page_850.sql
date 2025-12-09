-- liquibase formatted sql
-- changeset HALO:1764329068080 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_850.sql
-- sqlcl_snapshot src/database/halo/views/view_page_850.sql:null:5966454fd14c13150d6f00eb002492931192310b:create

create or replace force editionable view halo.view_page_850 (
    master_id,
    master_title,
    master_type,
    organization,
    product,
    study,
    process,
    workflow,
    destination,
    territory,
    "PV COUNTRY HEAD",
    email,
    phone,
    address,
    "LOCALLY NOMINATED?",
    final_approved
) as
    select
        gm.master_id                                     as master_id,
        gm.master_title                                  as master_title,
        gm.type                                          as master_type,
        gm.orgentity                                     as organization,
        gm.product                                       as product,
        gm.study                                         as study,
        gm.process                                       as process,
        gm.wf_name                                       as workflow,
        gm.dest_orgentity                                as destination,
        child_char255_1                                  as territory,
        child_char255_2                                  as "PV COUNTRY HEAD",
        child_char255_3                                  as email,
        child_char255_4                                  as phone,
        child_char4000_1                                 as address,
        decode(child_num_1, 1, 'Yes', 2, 'No',
               null)                                     "LOCALLY NOMINATED?",
        decode(master_workflow_complete, 1, 'Yes', 'No') as final_approved
    from
             view_gom_process_master gm
        join gom_process_child on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 850;

