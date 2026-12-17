# Learn Ruby by examples

214 tiny Ruby programs, in order. Each one teaches a single new thing, and builds only on the ones before it. After each section, a quiz of small coding challenges lets you test yourself. They are written for people who can already program but are new to Ruby. They use modern Ruby (4.0) and nothing beyond what comes with it: the core language, plus a few parts of the standard library, such as Minitest for testing and OptionParser for command-line options.

## Getting started

Install Ruby 4.0 or newer. On macOS, `brew install ruby` and add it to your PATH as Homebrew explains; elsewhere, use a version manager such as [mise](https://mise.jdx.dev), rbenv or chruby, or see [ruby-lang.org](https://www.ruby-lang.org/en/downloads/). Check with `ruby -v`: the Ruby that comes with macOS is too old. Then run a lesson by its number:

```sh
./run 1
./run 209 Ada 3    # anything after the number goes to the program
```

Without the script (on Windows, for example), run the file directly:

```sh
ruby 01_printing/001_hello_world.rb
```

## Layout

Each section has its own folder, holding its lessons in order, followed by its quiz and the worked answers:

```text
01_printing/
    001_hello_world.rb
    ...
    008_print_to_stderr.rb
    quiz.rb            # ./quiz 1
    quiz_answers.rb
02_variables/
...
```

A lesson that needs several files is a folder of its own, started by its `main.rb`, such as `11_modules/121_files/`.

## How to use a lesson

1. Open the file and read the comment at the top, then the code.
2. Guess what it prints, then run it.
3. Uncomment the lines marked `ERROR`, one at a time, and run it again. Each shows a mistake that Ruby catches, with the error it raises. Unlike a compiler, Ruby finds most mistakes only when the line runs, so the rest of the program runs first. Running with `ruby -w` adds warnings about likely mistakes.
4. Do the `TRY IT` exercise at the bottom.

A few programs fail on purpose, to show what failure looks like. Their top comment says so.

## Quizzes

Each section ends with a quiz, 336 challenges in all. The early quizzes have many one-line challenges, and the later ones have fewer but larger ones.

```sh
./quiz 5      # check quiz 5
./quiz 5 3    # check only challenge 3, with full details
```

1. Open the quiz file in the section folder, such as `05_objects_and_references/quiz.rb`.
2. Replace each `todo` with your own code. Every challenge names the lesson to go back to if you are stuck.
3. Run the quiz as often as you like. It lists each challenge as `ok`, `todo` or `FAILED`, and shows your score.

Worked answers are next to each quiz, in `quiz_answers.rb`. To start a quiz again, run `git restore 05_objects_and_references/quiz.rb`.

Without the script: `ruby quiz 05_objects_and_references/quiz.rb`

## Editors

In VS Code or Cursor, install the recommended extensions when asked (Ruby LSP and the rdbg debugger). The Run and Debug view then has configurations to run or debug the lesson or quiz that is open in the editor.

## Lessons

- [Printing](#printing) (001-008)
- [Variables](#variables) (009-016)
- [Basic types](#basic-types) (017-028)
- [Methods and control flow](#methods-and-control-flow) (029-046)
- [Objects and references](#objects-and-references) (047-057)
- [Arrays and strings](#arrays-and-strings) (058-072)
- [Classes](#classes) (073-081)
- [Pattern matching](#pattern-matching) (082-095)
- [Collections](#collections) (096-107)
- [Errors](#errors) (108-118)
- [Modules](#modules) (119-124)
- [Inheritance and mixins](#inheritance-and-mixins) (125-140)
- [Scope](#scope) (141-147)
- [Blocks, procs and lambdas](#blocks-procs-and-lambdas) (148-158)
- [Enumerables](#enumerables) (159-172)
- [Memory](#memory) (173-177)
- [Testing](#testing) (178-182)
- [Concurrency](#concurrency) (183-192)
- [Fibers](#fibers) (193-197)
- [Metaprogramming](#metaprogramming) (198-205)
- [Open classes](#open-classes) (206-208)
- [Programs](#programs) (209-214)

### Printing

- [001](01_printing/001_hello_world.rb) Hello, world
- [002](01_printing/002_comments.rb) Comments
- [003](01_printing/003_interpolation.rb) Putting values inside text
- [004](01_printing/004_puts_print_p.rb) puts, print and p
- [005](01_printing/005_inspect.rb) Seeing inside values with inspect
- [006](01_printing/006_width_and_alignment.rb) Width and alignment
- [007](01_printing/007_precision.rb) Precision
- [008](01_printing/008_print_to_stderr.rb) Printing errors with warn

**Quiz 1:** [20 challenges](01_printing/quiz.rb) ([answers](01_printing/quiz_answers.rb))

### Variables

- [009](02_variables/009_assignment.rb) Creating variables
- [010](02_variables/010_dynamic_typing.rb) Values have types, variables do not
- [011](02_variables/011_compound_assignment.rb) Updating a variable with += and friends
- [012](02_variables/012_parallel_assignment.rb) Assigning several variables at once
- [013](02_variables/013_nil.rb) nil, the value for "nothing"
- [014](02_variables/014_constants.rb) Constants
- [015](02_variables/015_global_variables.rb) Global variables
- [016](02_variables/016_unused_variables.rb) Unused variables and underscores

**Quiz 2:** [15 challenges](02_variables/quiz.rb) ([answers](02_variables/quiz_answers.rb))

### Basic types

- [017](03_basic_types/017_integers.rb) Integers never overflow
- [018](03_basic_types/018_integer_literals.rb) Ways to write integers
- [019](03_basic_types/019_integer_division.rb) Integer division and remainder
- [020](03_basic_types/020_floats.rb) Decimal numbers
- [021](03_basic_types/021_rational_and_complex.rb) Exact fractions with Rational
- [022](03_basic_types/022_booleans_and_truthiness.rb) true, false and truthiness
- [023](03_basic_types/023_symbols.rb) Symbols
- [024](03_basic_types/024_conversions.rb) Converting between types
- [025](03_basic_types/025_comparisons.rb) Comparing values
- [026](03_basic_types/026_math.rb) Arithmetic and the Math module
- [027](03_basic_types/027_bit_operations.rb) Bit operations
- [028](03_basic_types/028_ranges.rb) Ranges

**Quiz 3:** [25 challenges](03_basic_types/quiz.rb) ([answers](03_basic_types/quiz_answers.rb))

### Methods and control flow

- [029](04_methods_and_flow/029_methods.rb) Defining methods
- [030](04_methods_and_flow/030_parameters.rb) Parameters
- [031](04_methods_and_flow/031_keyword_arguments.rb) Keyword arguments
- [032](04_methods_and_flow/032_return_values.rb) Return values
- [033](04_methods_and_flow/033_everything_is_an_expression.rb) Everything has a value
- [034](04_methods_and_flow/034_if_else.rb) if, elsif and else
- [035](04_methods_and_flow/035_unless_and_modifiers.rb) unless, and conditions at the end of a line
- [036](04_methods_and_flow/036_and_or_ternary.rb) && and || give back one of their values
- [037](04_methods_and_flow/037_case_when.rb) case and when
- [038](04_methods_and_flow/038_while_and_until.rb) while and until
- [039](04_methods_and_flow/039_loop_and_break.rb) loop and break
- [040](04_methods_and_flow/040_times_upto_step.rb) Counting with times, upto, downto and step
- [041](04_methods_and_flow/041_iterating_ranges.rb) Looping over ranges
- [042](04_methods_and_flow/042_for_vs_each.rb) for loops, and why Ruby code uses each
- [043](04_methods_and_flow/043_next.rb) next: skipping to the next round
- [044](04_methods_and_flow/044_catch_and_throw.rb) Leaving nested loops with catch and throw
- [045](04_methods_and_flow/045_splat_parameters.rb) Any number of arguments
- [046](04_methods_and_flow/046_endless_methods.rb) One-line methods

**Quiz 4:** [25 challenges](04_methods_and_flow/quiz.rb) ([answers](04_methods_and_flow/quiz_answers.rb))

### Objects and references

- [047](05_objects_and_references/047_everything_is_an_object.rb) Everything is an object
- [048](05_objects_and_references/048_variables_are_references.rb) Variables refer to objects
- [049](05_objects_and_references/049_mutation_vs_reassignment.rb) Changing an object or pointing at another
- [050](05_objects_and_references/050_passing_to_methods.rb) Passing objects to methods
- [051](05_objects_and_references/051_dup_and_clone.rb) Copying objects with dup and clone
- [052](05_objects_and_references/052_shallow_and_deep_copies.rb) Shallow and deep copies
- [053](05_objects_and_references/053_freeze.rb) Freezing objects
- [054](05_objects_and_references/054_frozen_string_literals.rb) Frozen string literals
- [055](05_objects_and_references/055_immediate_values.rb) Small values are shared
- [056](05_objects_and_references/056_bang_methods.rb) Methods ending in !
- [057](05_objects_and_references/057_shared_object_traps.rb) The shared object trap

**Quiz 5:** [16 challenges](05_objects_and_references/quiz.rb) ([answers](05_objects_and_references/quiz_answers.rb))

### Arrays and strings

- [058](06_arrays_and_strings/058_arrays.rb) Arrays
- [059](06_arrays_and_strings/059_indexing.rb) Reading elements by position
- [060](06_arrays_and_strings/060_iterating_arrays.rb) Looping over an array
- [061](06_arrays_and_strings/061_slicing.rb) Taking part of an array
- [062](06_arrays_and_strings/062_changing_arrays.rb) Adding and removing elements
- [063](06_arrays_and_strings/063_array_operations.rb) Combining arrays
- [064](06_arrays_and_strings/064_strings.rb) Strings
- [065](06_arrays_and_strings/065_building_strings.rb) Building up text
- [066](06_arrays_and_strings/066_characters.rb) Characters and positions in a string
- [067](06_arrays_and_strings/067_encodings.rb) Strings are UTF-8
- [068](06_arrays_and_strings/068_searching_strings.rb) Searching and replacing in text
- [069](06_arrays_and_strings/069_splitting_and_joining.rb) Splitting text into pieces
- [070](06_arrays_and_strings/070_parsing.rb) Turning text into values
- [071](06_arrays_and_strings/071_string_literals.rb) Other ways to write strings
- [072](06_arrays_and_strings/072_regular_expressions.rb) Regular expressions

**Quiz 6:** [27 challenges](06_arrays_and_strings/quiz.rb) ([answers](06_arrays_and_strings/quiz_answers.rb))

### Classes

- [073](07_classes/073_classes.rb) Classes
- [074](07_classes/074_attr_accessors.rb) Reading and writing attributes
- [075](07_classes/075_self.rb) self
- [076](07_classes/076_class_methods.rb) Methods on the class itself
- [077](07_classes/077_to_s_and_inspect.rb) Printing your own objects
- [078](07_classes/078_equality.rb) When are two objects equal?
- [079](07_classes/079_visibility.rb) Public, private and protected methods
- [080](07_classes/080_struct.rb) Struct: a quick class for plain data
- [081](07_classes/081_data.rb) Data: values that never change

**Quiz 7:** [20 challenges](07_classes/quiz.rb) ([answers](07_classes/quiz_answers.rb))

### Pattern matching

- [082](08_pattern_matching/082_symbols_as_enums.rb) A fixed set of choices
- [083](08_pattern_matching/083_case_in.rb) Pattern matching with case and in
- [084](08_pattern_matching/084_no_matching_pattern.rb) When no pattern matches
- [085](08_pattern_matching/085_alternatives_and_ranges.rb) Several values in one pattern
- [086](08_pattern_matching/086_array_patterns.rb) Matching arrays
- [087](08_pattern_matching/087_hash_patterns.rb) Matching hashes
- [088](08_pattern_matching/088_binding_with_arrow.rb) Naming what matched with =\>
- [089](08_pattern_matching/089_guards.rb) Extra conditions with if and unless
- [090](08_pattern_matching/090_pin_operator.rb) Matching against a variable with ^
- [091](08_pattern_matching/091_find_pattern.rb) Finding a match anywhere in an array
- [092](08_pattern_matching/092_variants_with_data.rb) Choices that carry data
- [093](08_pattern_matching/093_deconstruct.rb) Making your own classes matchable
- [094](08_pattern_matching/094_one_line_patterns.rb) Patterns in a single line
- [095](08_pattern_matching/095_nil_and_safe_navigation.rb) Handling values that may be nil

**Quiz 8:** [22 challenges](08_pattern_matching/quiz.rb) ([answers](08_pattern_matching/quiz_answers.rb))

### Collections

- [096](09_collections/096_stacks_and_queues.rb) Arrays as stacks and queues
- [097](09_collections/097_sorting.rb) Sorting
- [098](09_collections/098_hashes.rb) Hashes: looking up by key
- [099](09_collections/099_hash_iteration.rb) Looping over a hash
- [100](09_collections/100_hash_defaults.rb) Default values
- [101](09_collections/101_updating_hashes.rb) Changing hashes
- [102](09_collections/102_counting_and_grouping.rb) Counting and grouping
- [103](09_collections/103_sets.rb) Set: unique values
- [104](09_collections/104_hash_keys.rb) What makes a good hash key
- [105](09_collections/105_nested_data.rb) Nested data
- [106](09_collections/106_sorted_data.rb) Keeping data sorted
- [107](09_collections/107_priority_queue.rb) A queue where the largest comes out first

**Quiz 9:** [23 challenges](09_collections/quiz.rb) ([answers](09_collections/quiz_answers.rb))

### Errors

- [108](10_errors/108_raise.rb) raise: stopping with an error
- [109](10_errors/109_begin_rescue.rb) Handling errors with rescue
- [110](10_errors/110_rescuing_specific_errors.rb) Rescuing particular errors
- [111](10_errors/111_exception_hierarchy.rb) The family of errors
- [112](10_errors/112_ensure_and_else.rb) ensure and else
- [113](10_errors/113_rescue_in_methods_and_blocks.rb) rescue without begin
- [114](10_errors/114_retry.rb) Trying again with retry
- [115](10_errors/115_custom_errors.rb) Your own error classes
- [116](10_errors/116_reraising_and_cause.rb) Passing errors on, and wrapping them
- [117](10_errors/117_errors_or_nil.rb) Should it raise, or give nil?
- [118](10_errors/118_results_as_values.rb) Many results at once

**Quiz 10:** [16 challenges](10_errors/quiz.rb) ([answers](10_errors/quiz_answers.rb))

### Modules

- [119](11_modules/119_modules_as_namespaces.rb) Modules as namespaces
- [120](11_modules/120_module_functions.rb) Modules of helper methods
- [121](11_modules/121_files/main.rb) Code in several files
- [122](11_modules/122_nested_namespaces/main.rb) Nested namespaces in a folder of files
- [123](11_modules/123_private_constants.rb) Hiding parts of a module
- [124](11_modules/124_require_and_the_standard_library.rb) require: using the standard library

**Quiz 11:** [8 challenges](11_modules/quiz.rb) ([answers](11_modules/quiz_answers.rb))

### Inheritance and mixins

- [125](12_inheritance_and_mixins/125_inheritance.rb) Inheritance
- [126](12_inheritance_and_mixins/126_super.rb) Calling the parent's version with super
- [127](12_inheritance_and_mixins/127_method_lookup.rb) How Ruby finds a method
- [128](12_inheritance_and_mixins/128_duck_typing.rb) Duck typing
- [129](12_inheritance_and_mixins/129_mixins.rb) Sharing methods with modules
- [130](12_inheritance_and_mixins/130_comparable.rb) Comparable: comparisons from \<=\>
- [131](12_inheritance_and_mixins/131_enumerable.rb) Enumerable: list methods from each
- [132](12_inheritance_and_mixins/132_extend.rb) extend: adding a module's methods to one object
- [133](12_inheritance_and_mixins/133_prepend.rb) prepend: wrapping existing methods
- [134](12_inheritance_and_mixins/134_abstract_methods.rb) Methods subclasses must write
- [135](12_inheritance_and_mixins/135_operator_methods.rb) Defining operators
- [136](12_inheritance_and_mixins/136_coerce.rb) Letting numbers work with your class
- [137](12_inheritance_and_mixins/137_conversions.rb) Conversion methods
- [138](12_inheritance_and_mixins/138_type_checks.rb) Checking types when you must
- [139](12_inheritance_and_mixins/139_singleton_methods.rb) Methods on a single object
- [140](12_inheritance_and_mixins/140_the_object_model.rb) Classes are objects too

**Quiz 12:** [19 challenges](12_inheritance_and_mixins/quiz.rb) ([answers](12_inheritance_and_mixins/quiz_answers.rb))

### Scope

- [141](13_scope/141_method_scope.rb) Methods start with a clean slate
- [142](13_scope/142_block_scope.rb) Blocks can see the variables around them
- [143](13_scope/143_instance_variables.rb) Where instance variables live
- [144](13_scope/144_class_variables.rb) Class variables, and why to avoid them
- [145](13_scope/145_constant_lookup.rb) How constants are found
- [146](13_scope/146_binding.rb) binding: a scope as an object
- [147](13_scope/147_closures_keep_variables_alive.rb) Captured variables outlive their scope

**Quiz 13:** [10 challenges](13_scope/quiz.rb) ([answers](13_scope/quiz_answers.rb))

### Blocks, procs and lambdas

- [148](14_blocks_procs_lambdas/148_blocks.rb) Blocks
- [149](14_blocks_procs_lambdas/149_yield.rb) Writing methods that take a block
- [150](14_blocks_procs_lambdas/150_block_given.rb) Making the block optional
- [151](14_blocks_procs_lambdas/151_block_parameters.rb) Block parameters
- [152](14_blocks_procs_lambdas/152_explicit_block_parameter.rb) Taking the block as an object
- [153](14_blocks_procs_lambdas/153_procs.rb) Procs
- [154](14_blocks_procs_lambdas/154_lambdas.rb) Lambdas
- [155](14_blocks_procs_lambdas/155_return_in_procs_and_lambdas.rb) What return means in a block
- [156](14_blocks_procs_lambdas/156_closures.rb) Closures
- [157](14_blocks_procs_lambdas/157_symbol_to_proc_and_methods.rb) &:name and method objects
- [158](14_blocks_procs_lambdas/158_composition_and_currying.rb) Combining functions

**Quiz 14:** [16 challenges](14_blocks_procs_lambdas/quiz.rb) ([answers](14_blocks_procs_lambdas/quiz_answers.rb))

### Enumerables

- [159](15_enumerables/159_enumerable.rb) Enumerable: one set of methods for every collection
- [160](15_enumerables/160_map_select_reject.rb) map, select and reject
- [161](15_enumerables/161_filter_map_and_flat_map.rb) filter\_map and flat\_map
- [162](15_enumerables/162_reduce_and_sum.rb) Combining everything into one value
- [163](15_enumerables/163_with_index_and_with_object.rb) Counting along, and building a result
- [164](15_enumerables/164_zip_and_product.rb) zip, product and transpose
- [165](15_enumerables/165_take_and_drop.rb) Taking and dropping from the front
- [166](15_enumerables/166_searching.rb) Finding and testing
- [167](15_enumerables/167_min_max_and_sort_by.rb) Smallest, largest and ordered
- [168](15_enumerables/168_slices_and_chunks.rb) Working on groups of neighbours
- [169](15_enumerables/169_enumerators.rb) Enumerators: stepping through by hand
- [170](15_enumerables/170_enumerator_new.rb) Making your own sequences
- [171](15_enumerables/171_lazy.rb) Lazy enumerators
- [172](15_enumerables/172_custom_enumerable.rb) A collection of your own, done properly

**Quiz 15:** [25 challenges](15_enumerables/quiz.rb) ([answers](15_enumerables/quiz_answers.rb))

### Memory

- [173](16_memory/173_garbage_collection.rb) Garbage collection
- [174](16_memory/174_cleanup_with_blocks.rb) Cleaning up with blocks
- [175](16_memory/175_finalizers.rb) Finalizers: code that runs after an object is collected
- [176](16_memory/176_weak_references.rb) Weak references
- [177](16_memory/177_weak_maps.rb) Remembering things about objects without keeping them alive

**Quiz 16:** [6 challenges](16_memory/quiz.rb) ([answers](16_memory/quiz_answers.rb))

### Testing

- [178](17_testing/178_minitest.rb) Writing a test
- [179](17_testing/179_assertions.rb) Kinds of assertion
- [180](17_testing/180_errors_and_skips.rb) Testing errors, and skipping tests
- [181](17_testing/181_setup_and_teardown.rb) Shared set-up with setup and teardown
- [182](17_testing/182_specs.rb) Spec style

**Quiz 17:** [5 challenges](17_testing/quiz.rb) ([answers](17_testing/quiz_answers.rb))

### Concurrency

- [183](18_concurrency/183_threads.rb) Starting a thread
- [184](18_concurrency/184_thread_values.rb) Getting a result from a thread
- [185](18_concurrency/185_the_gvl.rb) Threads, waiting and the GVL
- [186](18_concurrency/186_race_conditions.rb) Race conditions
- [187](18_concurrency/187_mutex.rb) Mutex: one thread at a time
- [188](18_concurrency/188_queue.rb) Queues: passing work between threads
- [189](18_concurrency/189_sized_queue.rb) SizedQueue: slowing down a fast producer
- [190](18_concurrency/190_condition_variable.rb) Waiting for a condition
- [191](18_concurrency/191_thread_locals.rb) Variables that belong to one thread
- [192](18_concurrency/192_ractors.rb) Ractors: running Ruby in parallel

**Quiz 18:** [11 challenges](18_concurrency/quiz.rb) ([answers](18_concurrency/quiz_answers.rb))

### Fibers

- [193](19_fibers/193_fibers.rb) Fibers do nothing until resumed
- [194](19_fibers/194_passing_values.rb) Passing values in and out of a fiber
- [195](19_fibers/195_generators.rb) Fibers behind enumerators
- [196](19_fibers/196_scheduling_by_hand.rb) Taking turns: a tiny scheduler
- [197](19_fibers/197_fiber_scheduler.rb) Non-blocking fibers with a scheduler

**Quiz 19:** [5 challenges](19_fibers/quiz.rb) ([answers](19_fibers/quiz_answers.rb))

### Metaprogramming

- [198](20_metaprogramming/198_send.rb) Calling a method by name
- [199](20_metaprogramming/199_define_method.rb) Defining methods while the program runs
- [200](20_metaprogramming/200_method_missing.rb) Answering any method with method\_missing
- [201](20_metaprogramming/201_class_macros.rb) Writing your own attr\_accessor
- [202](20_metaprogramming/202_introspection.rb) Looking inside objects
- [203](20_metaprogramming/203_hooks.rb) Hooks: running code when classes change
- [204](20_metaprogramming/204_instance_eval_and_dsls.rb) Building a small language with instance\_eval
- [205](20_metaprogramming/205_class_eval_and_reopening.rb) Changing classes from outside with class\_eval

**Quiz 20:** [11 challenges](20_metaprogramming/quiz.rb) ([answers](20_metaprogramming/quiz_answers.rb))

### Open classes

- [206](21_open_classes/206_reopening_classes.rb) Classes are never closed
- [207](21_open_classes/207_monkey_patching.rb) Monkey patching core classes
- [208](21_open_classes/208_refinements.rb) Refinements: patches with a limited reach

**Quiz 21:** [4 challenges](21_open_classes/quiz.rb) ([answers](21_open_classes/quiz_answers.rb))

### Programs

- [209](22_programs/209_arguments.rb) Command-line arguments
- [210](22_programs/210_option_parser.rb) Options like --verbose with OptionParser
- [211](22_programs/211_stdin.rb) Reading input
- [212](22_programs/212_files.rb) Reading and writing files
- [213](22_programs/213_exit_codes.rb) Exit codes
- [214](22_programs/214_calculator.rb) Putting it together: a calculator

**Quiz 22:** [7 challenges](22_programs/quiz.rb) ([answers](22_programs/quiz_answers.rb))
