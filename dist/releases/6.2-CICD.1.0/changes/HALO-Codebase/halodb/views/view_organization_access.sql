-- liquibase formatted sql
-- changeset HALODB:1764329883871 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\view_organization_access.sql
-- sqlcl_snapshot src/database/halodb/views/view_organization_access.sql:null:232efb2bcf290c790794e8295ba6d27cd8bbc1e0:create

create or replace force editionable view halodb.view_organization_access (
    parent_orgentity_id,
    child_orgentity_id,
    parent_orgentity_revision,
    child_orgentity_revision,
    entity_id
) as
    with parent_orgs_linked (
        oxo_orgentity_id,
        oxo_orgentity_linked_id,
        oxo_orgentity_revision,
        entity_id
    ) as (
        select
            m.master_id oxo_orgentity_id,
            m.master_id oxo_orgentity_linked_id,
            m.revision  oxo_orgentity_revision,
            m.entity_id
        from
            gom_process_master m,
            gom_orgentities    o
        where
                o.orgentities_id = m.master_id
            and o.revision = m.revision
            and m.current_revision = 1
            and nvl(m.master_deactivated, 0) = 0
        union all
        select
            parent_orgs_linked.oxo_orgentity_id,
            child_orgs.oxo_orgentity_linked_id,
            parent_orgs_linked.oxo_orgentity_revision,
            child_orgs.entity_id
        from
                 gom_orgentity_x_orgentity child_orgs
            join gom_orgentities    oc on child_orgs.oxo_orgentity_id = oc.orgentities_id
                                       and child_orgs.oxo_orgentity_revision = oc.revision
            join gom_process_master mc on oc.orgentities_id = mc.master_id
                                          and oc.revision = mc.revision
                                          and mc.current_revision = 1
                                          and nvl(mc.master_deactivated, 0) = 0
            join parent_orgs_linked on child_orgs.oxo_orgentity_id = parent_orgs_linked.oxo_orgentity_linked_id
                                       and child_orgs.oxo_orgentity_linked_id <> child_orgs.oxo_orgentity_id
    )            
/*if*/
        cycle /*in column*/ oxo_orgentity_linked_id /*then*/ set /*derived column*/ at_end to 1 /*else*/ default 0
    select distinct
        parent_orgs_linked.oxo_orgentity_id        parent_orgentity_id,
        parent_orgs_linked.oxo_orgentity_linked_id child_orgentity_id,
        parent_orgs_linked.oxo_orgentity_revision  parent_orgentity_revision,
        (
            select
                revision
            from
                gom_process_master
            where
                    master_id = parent_orgs_linked.oxo_orgentity_linked_id
                and current_revision = 1
        )                                          child_orgentity_revision,
        parent_orgs_linked.entity_id
    from
        parent_orgs_linked
    where
        exists (
            select
                1
            from
                gom_process_master
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_id = parent_orgs_linked.oxo_orgentity_linked_id
        );

