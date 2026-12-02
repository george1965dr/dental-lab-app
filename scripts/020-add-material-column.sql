  -- Adds an optional "Material" to each case (NexxZir 2.0, NexxZir-T, Bruxzir, PMMA).
  --
  -- Safe to run at any time and more than once:
  --  * It only ADDS a column. Every existing case keeps all of its data and simply
  --    has no material until someone picks one.
  --  * There is deliberately no CHECK constraint on the allowed names. The list of
  --    materials lives in the app's dropdown, so adding or renaming a material later
  --    never needs another database change (and can never block saving an old case).
  --
  -- Run this in the Supabase SQL Editor BEFORE using the new Material dropdown.
  
  ALTER TABLE cases ADD COLUMN IF NOT EXISTS material TEXT;
  
  COMMENT ON COLUMN cases.material IS 'Restoration material chosen at case entry (e.g. NexxZir 2.0, NexxZir-T, Bruxzir, PMMA)';
