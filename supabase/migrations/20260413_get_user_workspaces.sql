CREATE OR REPLACE FUNCTION get_user_workspaces()
RETURNS SETOF workspaces
LANGUAGE sql
SECURITY DEFINER
AS $$
  SELECT DISTINCT w.*
  FROM workspaces w
  LEFT JOIN workspace_members wm ON wm.workspace_id = w.id
  WHERE w.owner_id = auth.uid() OR wm.user_id = auth.uid()
  ORDER BY w.created_at;
$$;
