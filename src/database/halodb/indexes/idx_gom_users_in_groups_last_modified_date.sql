create index halodb.idx_gom_users_in_groups_last_modified_date on
    halodb.gom_users_in_groups (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"5fda81a452282ef6493c87c7a20e077f1d8049a4","type":"INDEX","name":"IDX_GOM_USERS_IN_GROUPS_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_USERS_IN_GROUPS_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USERS_IN_GROUPS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}