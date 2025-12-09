-- liquibase formatted sql
-- changeset HALO:1764329075688 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_user_access_user_org_bu.sql
-- sqlcl_snapshot src/database/halo/views/view_user_access_user_org_bu.sql:null:71d18367c91a4c32db6d5b48567de5298554ed79:create

create or replace force editionable view halo.view_user_access_user_org_bu (
    user_id,
    user_login_id,
    user_fullname,
    orgentity_id
) as
    with parent_orgs_linked (
        oxo_orgentity_id,
        oxo_orgentity_linked_id
    ) as (
        select
            m.master_id oxo_orgentity_id,
            m.master_id oxo_orgentity_linked_id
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
            child_orgs.oxo_orgentity_linked_id
        from
                 gom_orgentity_x_orgentity child_orgs
            join gom_process_master on child_orgs.oxo_orgentity_id = master_id
                                       and current_revision = 1
                                       and nvl(master_deactivated, 0) = 0
                                       and child_orgs.oxo_orgentity_revision = revision
            join parent_orgs_linked on child_orgs.oxo_orgentity_id = parent_orgs_linked.oxo_orgentity_linked_id  /*recursive join*/
                                       and child_orgs.oxo_orgentity_linked_id <> child_orgs.oxo_orgentity_id
    )            
/*if*/
        cycle /*in column*/ oxo_orgentity_linked_id /*then*/ set /*derived column*/ at_end to 1 /*else*/ default 0
    select distinct
        gu.user_id,
        gu.user_login_id,
        gu.user_fullname,
        parent_orgs_linked.oxo_orgentity_linked_id orgentity_id
    from
        parent_orgs_linked,
        gom_users                    gu,
        gom_user_other_organizations oo
    where
            parent_orgs_linked.oxo_orgentity_id = oo.orgentity_id
        and oo.user_id = gu.user_id
        and nvl(gu.deleted, 0) = 0
        and nvl(gu.user_locked, 0) = 0
        and parent_orgs_linked.oxo_orgentity_linked_id in (
            select
                orgentity_id
            from
                gom_user_other_organizations
        ) /*restrict to organizations that are assigned to users*/;

