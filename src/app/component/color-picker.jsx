import skin from '../../data/skin'
import { combine } from '../utils'

const COLORS = [...'gZLOSIJT'];

export const ColorPicker = React.memo(({
    palette,
    setPalette,
    keymap,
}) => (
    <section className="container color-picker">
        {COLORS.map((color, i) => (
            <button
                key={color}
                className={color === palette.color ? 'selected' : null}
                style={{
                    backgroundColor: skin.block[color][0],
                    fontSize: "1rem",
                    fontFamily: ["DejaVu Sans Mono", "monospace"]
                }}
                onClick={() => setPalette(p => p.setColor(color))}>
                {keymap.getBinding(`color${i}`)?.name}
            </button>
        ))}
    </section>
));

