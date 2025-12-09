-- liquibase formatted sql
-- changeset HALO:1764329028545 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_clinical_studies.sql
-- sqlcl_snapshot src/database/halo/views/view_clinical_studies.sql:null:69e70c0f476420fd41f4ccaf52b8313801181847:create

create or replace force editionable view halo.view_clinical_studies (
    "Record ID",
    "Title",
    "Record type",
    "Sponsor",
    "Territories",
    "Status",
    "Phase",
    "Start date",
    "End date",
    "Project ID",
    "Objective(s) (FULLTEXT)",
    "Keyword(s)",
    "Focus",
    "Enrollment",
    "Investigator sites",
    "Investigator site IDs",
    "Territory_notes"
) as
    select
        gm.master_id     as "Record ID",
        gm.master_title  as "Title",
        gm.type          as "Record type",
        child_char255_1  as "Sponsor",
        gm.territory     as "Territories",
        child_char255_2  as "Status",
        child_char255_3  as "Phase",
        child_date_1     as "Start date",
        child_date_2     as "End date",
        child_char255_3  as "Project ID",
        child_char4000_5 as "Objective(s) (FULLTEXT)",
        child_char4000_2 as "Keyword(s)",
        child_char4000_3 as "Focus",
        child_char4000_4 as "Enrollment",
        (
            select
                listagg(site, '; ')
            from
                     view_investigator_sites vs
                join gom_orgentity_x_study gx on gx.oxs_orgentityid = vs.site_id
                                                 and gx.org_revision = vs.revision
            where
                    gx.oxs_studyid = gm.master_id
                and vs.current_revision = 1
        )                "Investigator sites",
        (
            select
                listagg(site_id, '; ')
            from
                     view_investigator_sites vs
                join gom_orgentity_x_study gx on gx.oxs_orgentityid = vs.site_id
                                                 and gx.org_revision = vs.revision
            where
                    gx.oxs_studyid = gm.master_id
                and vs.current_revision = 1
        )                "Investigator site IDs",
        child_char4000_6 as "Territory_notes"
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 104
        and nvl(master_deactivated, 0) = 0;

